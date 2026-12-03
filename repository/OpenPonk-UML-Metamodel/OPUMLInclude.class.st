"
An Include relationship specifies that a UseCase contains the behavior defined in another UseCase.
"
Class {
	#name : 'OPUMLInclude',
	#superclass : 'OPUMLElement',
	#instVars : [
		'addition',
		'includingCase'
	],
	#category : 'OpenPonk-UML-Metamodel-UseCases',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'UseCases'
}

{ #category : 'accessing' }
OPUMLInclude >> addition [
	"The UseCase that is to be included."
	^ addition
]

{ #category : 'accessing' }
OPUMLInclude >> addition: anUseCase [
	"The UseCase that is to be included."
	addition := anUseCase
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLInclude >> includingCase [
	"The UseCase which includes the addition and owns the Include relationship."
	^ includingCase
]

{ #category : 'accessing' }
OPUMLInclude >> includingCase: anUseCase [
	"The UseCase which includes the addition and owns the Include relationship."
	| anOldIncludingCase |
	anOldIncludingCase := includingCase.
	includingCase := anUseCase.
	(OPUMLToOneLink on: self identity slot: #includingCase:)
		oppositeToMany: #includes;
		updateFrom: anOldIncludingCase to: includingCase
]

{ #category : 'initialization' }
OPUMLInclude >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
		sharedGeneralizations at: #NamedElement.
	}
]

{ #category : 'initialization' }
OPUMLInclude >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Include put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLInclude >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Relationship' }
OPUMLInclude >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self addition ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self includingCase ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLInclude >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self includingCase ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLInclude >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self addition ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLInclude >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
