"
An InteractionConstraint is a Boolean expression that guards an operand in a CombinedFragment.
"
Class {
	#name : 'OPUMLInteractionConstraint',
	#superclass : 'OPUMLElement',
	#instVars : [
		'minint',
		'maxint'
	],
	#category : 'OpenPonk-UML-Metamodel-Interactions',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Interactions'
}

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> constrainedElements [
	^ (sharedGeneralizations at: #Constraint) constrainedElements
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> constrainedElements: anElement [
	(sharedGeneralizations at: #Constraint) constrainedElements: anElement
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> context [
	^ (sharedGeneralizations at: #Constraint) context
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> context: aNamespace [
	(sharedGeneralizations at: #Constraint) context: aNamespace
]

{ #category : 'initialization' }
OPUMLInteractionConstraint >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Constraint.
	}
]

{ #category : 'initialization' }
OPUMLInteractionConstraint >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Constraint put: (OPUMLConstraint newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #InteractionConstraint put: self.
]

{ #category : 'accessing' }
OPUMLInteractionConstraint >> maxint [
	"The maximum number of iterations of a loop"
	^ maxint
]

{ #category : 'accessing' }
OPUMLInteractionConstraint >> maxint: aValueSpecification [
	"The maximum number of iterations of a loop"
	| anOldMaxint |
	anOldMaxint := maxint.
	maxint := aValueSpecification.
	(OPUMLToOneLink on: self identity slot: #maxint:)
		beComposite;
		updateFrom: anOldMaxint to: maxint
]

{ #category : 'accessing' }
OPUMLInteractionConstraint >> minint [
	"The minimum number of iterations of a loop"
	^ minint
]

{ #category : 'accessing' }
OPUMLInteractionConstraint >> minint: aValueSpecification [
	"The minimum number of iterations of a loop"
	| anOldMinint |
	anOldMinint := minint.
	minint := aValueSpecification.
	(OPUMLToOneLink on: self identity slot: #minint:)
		beComposite;
		updateFrom: anOldMinint to: minint
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLInteractionConstraint >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self maxint ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self minint ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self specification ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLInteractionConstraint >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLInteractionConstraint >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLInteractionConstraint >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> specification [
	^ (sharedGeneralizations at: #Constraint) specification
]

{ #category : 'accessing - Constraint' }
OPUMLInteractionConstraint >> specification: aValueSpecification [
	(sharedGeneralizations at: #Constraint) specification: aValueSpecification
]

{ #category : 'subsetting' }
OPUMLInteractionConstraint >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - ParameterableElement' }
OPUMLInteractionConstraint >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLInteractionConstraint >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing - PackageableElement' }
OPUMLInteractionConstraint >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLInteractionConstraint >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
