"
A Dependency is a Relationship that signifies that a single model Element or a set of model Elements requires other model Elements for their specification or implementation. This means that the complete semantics of the client Element(s) are either semantically or structurally dependent on the definition of the supplier Element(s).
"
Class {
	#name : 'OPUMLDependency',
	#superclass : 'OPUMLElement',
	#instVars : [
		'clients',
		'suppliers'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLDependency >> clients [
	"The Element(s) dependent on the supplier Element(s). In some cases (such as a trace Abstraction) the assignment of direction (that is, the designation of the client Element) is at the discretion of the modeler and is a stipulation."
	^ clients ifNil: [ clients := (OPUMLManyToManyLinks on: self identity opposite: #clientDependencies) slotSelector: #clients; yourself ]
]

{ #category : 'accessing' }
OPUMLDependency >> clients: aNamedElement [
	"The Element(s) dependent on the supplier Element(s). In some cases (such as a trace Abstraction) the assignment of direction (that is, the designation of the client Element) is at the discretion of the modeler and is a stipulation."
	self clients replaceAllWith: aNamedElement
]

{ #category : 'initialization' }
OPUMLDependency >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
		sharedGeneralizations at: #PackageableElement.
	}
]

{ #category : 'initialization' }
OPUMLDependency >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Dependency put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLDependency >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDependency >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDependency >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLDependency >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Relationship' }
OPUMLDependency >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self clients do: [ :each | collectedElements addIfNotPresent: each ].
	self suppliers do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLDependency >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self clients asArray
]

{ #category : 'subsetting' }
OPUMLDependency >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing' }
OPUMLDependency >> suppliers [
	"The Element(s) on which the client Element(s) depend in some respect. The modeler may stipulate a sense of Dependency direction suitable for their domain."
	^ suppliers ifNil: [ suppliers := (OPUMLToManyLinks on: self identity) slotSelector: #suppliers; yourself ]
]

{ #category : 'accessing' }
OPUMLDependency >> suppliers: aNamedElement [
	"The Element(s) on which the client Element(s) depend in some respect. The modeler may stipulate a sense of Dependency direction suitable for their domain."
	self suppliers replaceAllWith: aNamedElement
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLDependency >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self suppliers asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDependency >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLDependency >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing - PackageableElement' }
OPUMLDependency >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLDependency >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
