"
A GeneralOrdering represents a binary relation between two OccurrenceSpecifications, to describe that one OccurrenceSpecification must occur before the other in a valid trace. This mechanism provides the ability to define partial orders of OccurrenceSpecifications that may otherwise not have a specified order.
"
Class {
	#name : 'OPUMLGeneralOrdering',
	#superclass : 'OPUMLElement',
	#instVars : [
		'before',
		'after'
	],
	#category : 'OpenPonk-UML-Metamodel-Interactions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Interactions'
}

{ #category : 'accessing' }
OPUMLGeneralOrdering >> after [
	"The OccurrenceSpecification referenced comes after the OccurrenceSpecification referenced by before."
	^ after
]

{ #category : 'accessing' }
OPUMLGeneralOrdering >> after: anOccurrenceSpecification [
	"The OccurrenceSpecification referenced comes after the OccurrenceSpecification referenced by before."
	| anOldAfter |
	anOldAfter := after.
	after := anOccurrenceSpecification.
	(OPUMLToOneLink on: self identity slot: #after:)
		oppositeToMany: #toBefores;
		updateFrom: anOldAfter to: after
]

{ #category : 'accessing' }
OPUMLGeneralOrdering >> before [
	"The OccurrenceSpecification referenced comes before the OccurrenceSpecification referenced by after."
	^ before
]

{ #category : 'accessing' }
OPUMLGeneralOrdering >> before: anOccurrenceSpecification [
	"The OccurrenceSpecification referenced comes before the OccurrenceSpecification referenced by after."
	| anOldBefore |
	anOldBefore := before.
	before := anOccurrenceSpecification.
	(OPUMLToOneLink on: self identity slot: #before:)
		oppositeToMany: #toAfters;
		updateFrom: anOldBefore to: before
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'initialization' }
OPUMLGeneralOrdering >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #NamedElement.
	}
]

{ #category : 'initialization' }
OPUMLGeneralOrdering >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #GeneralOrdering put: self.
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLGeneralOrdering >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLGeneralOrdering >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
